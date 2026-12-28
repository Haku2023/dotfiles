from paraview.simple import *

source = GetActiveSource()
view = GetActiveView()

if source is not None and view is not None:
    if len(source.CellData.keys()) > 0:
        # Convert cell data to point data
        result = CellDatatoPointData(Input=source)

        # Process all cell arrays
        result.ProcessAllArrays = 1

        # Preserve original cell data
        result.PassCellData = 1

        # Update visualization
        Show(result, view)
        Hide(source, view)
        SetActiveSource(result)
        Render(view)

    else:
        print("The selected source has no cell data.")
