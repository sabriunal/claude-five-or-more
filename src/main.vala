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

private class FiveOrMoreApp: Adw.Application
{
    /* Translators: name of the application, as displayed in the About dialog, some window managers, etc. */
    private const string PROGRAM_NAME = _("Five or More");

    internal const string KEY_SIZE = "size";
    internal const string KEY_BACKGROUND_COLOR = "background-color";
    internal const string KEY_THEME = "ball-theme";

    private GameWindow window;

    private const GLib.ActionEntry action_entries[] =
    {
        { "help",           help_cb         },
        { "about",          about_cb        },
        { "quit",           quit            }
    };

    private static int main (string[] args)
    {
        Intl.setlocale (LocaleCategory.ALL, "");
        Intl.bindtextdomain (GETTEXT_PACKAGE, LOCALE_DIRECTORY);
        Intl.bind_textdomain_codeset (GETTEXT_PACKAGE, "UTF-8");
        Intl.textdomain (GETTEXT_PACKAGE);

        Environment.set_application_name (PROGRAM_NAME);
        Environment.set_prgname (APP_ID);

        FiveOrMoreApp app = new FiveOrMoreApp ();
        return app.run (args);
    }

    private FiveOrMoreApp ()
    {
        Object (application_id: APP_ID,
                flags: ApplicationFlags.DEFAULT_FLAGS,
                resource_base_path: RESOURCE_PATH);
    }

    protected override void startup ()
    {
        base.startup ();

        Gtk.Window.set_default_icon_name (APP_ID);

        add_action_entries (action_entries, this);
        set_accels_for_action ("win.new-game",  { "<Control>n"  });
        set_accels_for_action ("app.quit",      { "<Control>q"  });
        set_accels_for_action ("app.help",      {          "F1" });
        set_accels_for_action ("app.about",     {   "<Shift>F1" });
    }

    protected override void activate ()
    {
        if (window == null)
        {
            window = new GameWindow (this);
        }

        window.present ();
    }

    private void help_cb ()
    {
        /* The help: URI is handled by the desktop, out of the Flatpak sandbox: other desktops than GNOME
         * (KDE for example) do not open it, and even Yelp cannot see the help installed in the sandbox.
         * The GNOME runtime ships Yelp, so start it from inside, where the help is installed. */
        string? yelp = Environment.find_program_in_path ("yelp");
        if (yelp == null)
        {
            GLib.warning ("Failed to show help: Yelp is not installed");
            return;
        }
        try
        {
            new Subprocess.newv ({ (!) yelp, "help:claude-five-or-more" }, SubprocessFlags.NONE);
        }
        catch (Error e)
        {
            GLib.warning ("Failed to show help: %s", e.message);
        }
    }

    private void about_cb ()
    {
        string [] authors = {
            /* Translators: About dialog text, name and email of one of the authors */
            _("Robert Szokovacs <szo@szo.hu>"),

            /* Translators: About dialog text, name and email of one of the authors */
            _("Szabolcs B\xc3\xa1n <shooby@gnome.hu>"),

            "Sabri Ünal"
        };

        string [] artists = {
            /* Translators: About dialog text, name of one of the artists */
            _("Callum McKenzie"),

            /* Translators: About dialog text, name of a website that provided some artworks */
            _("kenney.nl"),

            /* Translators: About dialog text, name of one of the artists */
            _("Robert Roth")
        };

        string [] documenters = {
            /* Translators: About dialog text, name of one of the documenters */
            _("Tiffany Antopolski"),

            /* Translators: About dialog text, name of one of the documenters */
            _("Lanka Rathnayaka")
        };

        /* Translators: About dialog text, first line of the copyright notice */
        string copyright = _("Copyright © 1997–2008 Free Software Foundation, Inc.") + "\n"

        /* Translators: About dialog text, second line of the copyright notice */
                         + _("Copyright © 2013–2014 Michael Catanzaro") + "\n"
                         + "Copyright © 2026 Sabri Ünal";

        var about = new Adw.AboutDialog ();
        about.application_name = PROGRAM_NAME;
        about.application_icon = APP_ID;
        about.developer_name = "Sabri Ünal";
        about.version = VERSION;
        /* Translators: About dialog text, describing the application */
        about.comments = _("GNOME port of the once-popular Color Lines game");
        about.copyright = copyright;
        about.license_type = Gtk.License.GPL_2_0;
        about.developers = authors;
        about.artists = artists;
        about.documenters = documenters;
        /* Translators: about dialog text; this string should be replaced by a text crediting yourselves and your translation team, or should be left empty. Do not translate literally! */
        about.translator_credits = _("translator-credits");
        about.website = "https://github.com/sabriunal/claude-five-or-more";
        about.issue_url = "https://github.com/sabriunal/claude-five-or-more/issues";
        about.present (window);
    }

}
