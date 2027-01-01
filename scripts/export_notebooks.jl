# Runs every Pluto notebook in notebooks/ and saves the results as web pages in files/.
#
# Run it from the root of the repository with:
#     julia scripts/export_notebooks.jl
#
# The pages in files/ are only replaced if every notebook runs without errors.

import Pkg
Pkg.activate(temp=true)
Pkg.add(name="PlutoSliderServer", version="1.10")
using PlutoSliderServer

const NOTEBOOK_DIR = "notebooks"
const WEBSITE_DIR = "files"

notebooks = filter(endswith(".jl"), readdir(NOTEBOOK_DIR))
isempty(notebooks) && error("No notebooks found in $(NOTEBOOK_DIR)/")

"""Count the cells in an exported notebook that stopped with an error."""
count_errors(state) = count(cell -> cell["errored"], values(state["cell_results"]))

# Export to a temporary folder first, so that a problem can't affect the website
output_dir = mktempdir()
problems = String[]

function check_notebooks(results)
    for session in results.notebook_sessions
        if session.run === nothing
            push!(problems, "$(session.path) could not be run")
        else
            n = count_errors(session.run.original_state)
            n > 0 && push!(problems, "$(session.path) has $n cell(s) with errors")
        end
    end
end

export_directory(
    NOTEBOOK_DIR;
    Export_output_dir=output_dir,
    Export_create_index=false,
    on_ready=check_notebooks,
)

pages = [replace(name, r"\.jl$" => ".html") for name in notebooks]
for page in pages
    isfile(joinpath(output_dir, page)) || push!(problems, "$page was not created")
end

isempty(problems) || error("The website was not updated:\n  " * join(problems, "\n  "))

for page in pages
    cp(joinpath(output_dir, page), joinpath(WEBSITE_DIR, page); force=true)
    println("Exported $(joinpath(WEBSITE_DIR, page))")
end
