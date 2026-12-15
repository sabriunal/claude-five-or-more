project('claude-five-or-more', ['c', 'vala'],
  version: '49.0',
  meson_version: '>= 1.0.0',
  license: 'GPL-2.0-or-later'
)

gnome = import('gnome')
i18n = import('i18n')

application_id = 'io.github.sabriunal.claude-five-or-more'
resource_path  = '/io/github/sabriunal/claude-five-or-more'

locale_dir  = join_paths (get_option ('prefix'), get_option ('localedir'))
po_dir      = join_paths (meson.project_source_root (), 'po')
data_dir    = join_paths (get_option ('prefix'), get_option ('datadir'))
bindir      = join_paths (get_option ('prefix'), get_option ('bindir'))

# Dependencies
gee_dep = dependency('gee-0.8')
gio_dep = dependency('gio-2.0', version: '>= 2.80')
glib_dep = dependency('glib-2.0', version: '>= 2.80')
gtk_dep = dependency('gtk4', version: '>= 4.18')
adw_dep = dependency('libadwaita-1', version: '>= 1.8')
librsvg_dep = dependency('librsvg-2.0', version: '>= 2.52.0')

libgnome_games_support = subproject ('libgnome-games-support',
                                     default_options: 'superproject_name=claude-five-or-more')
libgnome_games_support_dep = libgnome_games_support.get_variable ('lggs_dependency')

# Libraries
cc = meson.get_compiler('c')
libmath_dep = cc.find_library('m')

# Configuration
conf = configuration_data()

conf.set_quoted('GETTEXT_PACKAGE', meson.project_name())
conf.set_quoted('LOCALE_DIRECTORY', locale_dir)
conf.set_quoted('VERSION', meson.project_version())
conf.set_quoted('APP_ID', application_id)
conf.set_quoted('RESOURCE_PATH', resource_path)

configure_file(output: 'config.h', configuration: conf)
config_h_dir = include_directories('.')

add_project_arguments([
    '-include', 'config.h'
  ],
  language: 'c'
)

gnome.post_install(
  glib_compile_schemas: true,
  gtk_update_icon_cache: true,
  update_desktop_database: true,
)

# Subdirs
subdir('data')
subdir('help')
subdir('po')
subdir('src')
