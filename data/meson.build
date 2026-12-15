# Desktop file
desktop = application_id + '.desktop'
desktop_file = i18n.merge_file (
  input: desktop + '.in',
  output: desktop,
  type: 'desktop',
  po_dir: po_dir,
  install: true,
  install_dir: join_paths (data_dir, 'applications')
)
desktop_file_validate = find_program('desktop-file-validate', required: false)
if desktop_file_validate.found()
  test(
    'validate-desktop',
    desktop_file_validate,
    args: [
      desktop_file.full_path()
    ]
  )
endif

# Icons
install_data (join_paths ('icons', application_id + '.svg'),
              install_dir: join_paths (data_dir, 'icons', 'hicolor', 'scalable', 'apps'))
install_data (join_paths ('icons', application_id + '-symbolic.svg'),
              install_dir: join_paths (data_dir, 'icons', 'hicolor', 'symbolic', 'apps'))

# Make D-Bus activatable
service_conf = configuration_data ()
service_conf.set ('bindir', bindir)

service = application_id + '.service'

configure_file (
  input: service + '.in',
  output: service,
  install: true,
  install_dir: join_paths (data_dir, 'dbus-1', 'services'),
  configuration: service_conf
)

# metainfo
metainfo = application_id + '.metainfo.xml'
metainfo_file = i18n.merge_file (
  input: metainfo + '.in',
  output: metainfo,
  type: 'xml',
  po_dir: po_dir,
  install: true,
  install_dir: join_paths (data_dir, 'metainfo'),
)
appstreamcli = find_program('appstreamcli', required: false)
if appstreamcli.found()
  test(
    'validate-metainfo', appstreamcli,
    args: [
      'validate', '--no-net', '--explain', metainfo_file.full_path()
    ]
  )
endif

# Gschema
install_data (application_id + '.gschema.xml',
  install_dir: join_paths (data_dir, 'glib-2.0', 'schemas')
)
glib_compile_schemas = find_program('glib-compile-schemas', required: false)
if glib_compile_schemas.found()
  test('validate-schema', glib_compile_schemas,
    args: ['--strict', '--dry-run', meson.current_source_dir()])
endif

# Gresource
resource_files = files (application_id + '.gresource.xml')
resources = gnome.compile_resources ('claude-five-or-more', resource_files)

# Manpage
install_man (
  meson.project_name() + '.6'
)
