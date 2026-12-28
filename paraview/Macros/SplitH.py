from paraview.simple import *

layout = GetLayout()

active_view = GetActiveView()
if active_view is None:
    active_view = CreateView("RenderView")
    AssignViewToLayout(view=active_view, layout=layout, hint=0)

# Get location/index of the active view in the layout
location = layout.GetViewLocation(active_view)

# Split horizontally at that location
new_cell = layout.SplitHorizontal(location, 0.5)

new_view = CreateView("RenderView")
AssignViewToLayout(view=new_view, layout=layout, hint=new_cell)

SetActiveView(new_view)
Render()
