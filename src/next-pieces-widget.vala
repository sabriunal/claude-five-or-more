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

private class NextPiecesWidget : Gtk.DrawingArea
{
    private Settings settings;
    private Game? game;
    private ThemeRenderer? theme;

    private Gee.ArrayList<Piece> local_pieces_queue;

    internal NextPiecesWidget (Settings settings, Game game, ThemeRenderer theme)
    {
        this.settings = settings;
        this.game = game;
        this.theme = theme;

        valign = Gtk.Align.CENTER;
        set_draw_func (draw);

        /* Translators: accessible description of the widget showing the next pieces to be added to the board */
        update_property (Gtk.AccessibleProperty.LABEL, _("Next pieces"), -1);

        set_queue_size ();
        game.board.board_changed.connect (() => {
            set_queue_size ();
            queue_draw ();
        });

        local_pieces_queue = game.next_pieces_queue;
        queue_changed_cb (local_pieces_queue);

        game.queue_changed.connect (queue_changed_cb);
        theme.theme_changed.connect (queue_draw);
    }

    private void set_queue_size ()
    {
        content_width = ThemeRenderer.DEFAULT_SPRITE_SIZE * game.n_next_pieces;
        content_height = ThemeRenderer.DEFAULT_SPRITE_SIZE;
    }

    private void queue_changed_cb (Gee.ArrayList<Piece> next_pieces_queue)
    {
        local_pieces_queue = next_pieces_queue;
        queue_draw ();
    }

    private void draw (Gtk.DrawingArea area, Cairo.Context cr, int width, int height)
    {
        if (theme == null)
            return;

        for (int i = 0; i < local_pieces_queue.size; i++)
        {
            theme.render_sprite (cr,
                                 local_pieces_queue[i].id,
                                 0,
                                 i * ThemeRenderer.DEFAULT_SPRITE_SIZE,
                                 (height / 2) - (ThemeRenderer.DEFAULT_SPRITE_SIZE / 2),
                                 ThemeRenderer.DEFAULT_SPRITE_SIZE);
        }
    }
}
