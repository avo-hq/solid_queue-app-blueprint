# Insert templates here

# The published blueprint inlines the files. A local checkout reads them from disk.
files ||= Dir.chdir(File.expand_path("template", __dir__)) do
  Dir["app/**/*"].select { |path| File.file?(path) }.to_h { |path| [path, File.read(path)] }
end

# === Add routes ===
route_contents = <<-ROUTES
  # Avo admin panel
  if defined? ::Avo
    Avo::Engine.routes.draw do
      resource :solid_queue_control, only: :update
    end
  end
ROUTES
route route_contents

# === Copy template files ===
files.each do |path, contents|
  file path, contents
end
