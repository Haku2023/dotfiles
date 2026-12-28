from paraview.simple import *

view = GetActiveView()

if view is not None:
    layout = GetLayout(view)

    if layout is not None:
        location = layout.GetViewLocation(view)

        layout.RemoveView(view)
        Delete(view)

        # Collapse the empty cell so the neighboring view expands
        layout.Collapse(location)

    SetActiveView(None)
