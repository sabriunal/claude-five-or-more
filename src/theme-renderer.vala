/*
 * Color lines for GNOME
 * Copyright © 1999 Free Software Foundation
 * Authors: Robert Szokovacs <szo@szo.hu>
 *          Szabolcs Ban <shooby@gnome.hu>
 *          Karuna Grewal <karunagrewal98@gmail.com>
 *          Ruxandra Simion <ruxandra.simion93@gmail.com>
 * Copyright © 2007 Christian Persch
 *
 * This game is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2, or (at your option)
 * any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, see <https://www.gnu.org/licenses/>.
 */

private class ThemeRenderer
{
    private Settings settings;

    internal const int DEFAULT_SPRITE_SIZE = 20;
    private double sprite_sheet_width;
    private double sprite_sheet_height;
    private double theme_sprite_size;

    private string theme_name;
    private Rsvg.Handle? theme = null;
    internal const string themes[] = {
            "balls.svg",
            "shapes.svg",
            "tango.svg",
    };

    /* rendered sprite sheets, by sprite size and scale factor */
    private HashTable<string, Cairo.Pattern> tile_patterns = new HashTable<string, Cairo.Pattern> (str_hash, str_equal);

    internal signal void theme_changed ();

    internal ThemeRenderer (Settings settings)
    {
        this.settings = settings;

        settings.changed[FiveOrMoreApp.KEY_THEME].connect (change_theme_cb);
        change_theme_cb ();
    }

    private void change_theme_cb ()
    {
        theme_name = settings.get_string (FiveOrMoreApp.KEY_THEME);

        try
        {
            load_theme (theme_name);
        }
        catch (Error e)
        {
            GLib.warning ("Unable to load chosen theme: %s", e.message);
            theme_name = settings.get_default_value (FiveOrMoreApp.KEY_THEME).get_string ();

            try
            {
                load_theme (theme_name);
            }
            catch (Error e)
            {
                GLib.warning ("Unable to load default theme: %s", e.message);
            }
        }
    }

    private void load_theme (string name) throws Error
    {
        Bytes bytes = resources_lookup_data (RESOURCE_PATH + "/themes/" + name, ResourceLookupFlags.NONE);
        theme = new Rsvg.Handle.from_data (bytes.get_data ());
        theme.get_intrinsic_size_in_pixels (out sprite_sheet_width, out sprite_sheet_height);
        theme_sprite_size = sprite_sheet_height / Game.N_TYPES;

        tile_patterns.remove_all ();
        theme_changed ();
    }

    private Cairo.Pattern get_pattern (Cairo.Context cr, int sprite_size)
    {
        double x_scale, y_scale;
        cr.get_target ().get_device_scale (out x_scale, out y_scale);
        int scale = int.max ((int) Math.ceil (x_scale), 1);

        string key = @"$sprite_size@$scale";
        unowned Cairo.Pattern? cached = tile_patterns.lookup (key);
        if (cached != null)
            return (!) cached;

        int n_columns = (int) Math.round (sprite_sheet_width / theme_sprite_size);
        var surface = new Cairo.ImageSurface (Cairo.Format.ARGB32,
                                              n_columns * sprite_size * scale,
                                              Game.N_TYPES * sprite_size * scale);
        surface.set_device_scale (scale, scale);

        if (theme != null)
        {
            var cr_sheet = new Cairo.Context (surface);
            Rsvg.Rectangle viewport = { 0.0, 0.0, n_columns * sprite_size, Game.N_TYPES * sprite_size };
            try
            {
                theme.render_document (cr_sheet, viewport);
            }
            catch (Error e)
            {
                GLib.warning ("Unable to render theme: %s", e.message);
            }
        }

        var pattern = new Cairo.Pattern.for_surface (surface);
        tile_patterns.insert (key, pattern);
        return pattern;
    }

    internal void render_sprite (Cairo.Context cr, int type, int animation, double x, double y, int size)
    {
        if (size <= 0)
            return;

        Cairo.Pattern tile_pattern = get_pattern (cr, size);

        var texture_x = size * animation;
        var texture_y = size * type;

        var m = Cairo.Matrix.identity ();
        m.translate (texture_x - x, texture_y - y);
        tile_pattern.set_matrix (m);

        cr.set_source (tile_pattern);
        cr.rectangle (x, y, size, size);
        cr.fill ();
    }
}
