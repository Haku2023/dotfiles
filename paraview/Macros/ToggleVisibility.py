from paraview.simple import *

source = GetActiveSource()
view = GetActiveView()

if source is not None and view is not None:
    rep = GetRepresentation(source, view)
    rep.Visibility = int(not rep.Visibility)
    Render(view)
