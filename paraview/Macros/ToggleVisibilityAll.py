from paraview.simple import *
from paraview import servermanager


def toggle_all_visibility():
    view = GetActiveView()

    if view is None:
        return

    # Check whether any pipeline item is visible
    for source in GetSources().values():
        for port in range(source.GetNumberOfOutputPorts()):
            output = OutputPort(source, port)
            rep = servermanager.GetRepresentation(output, view)

            if rep is not None and rep.Visibility:
                HideAll(view)
                Render(view)
                return

    # All pipeline items are hidden
    ShowAll(view)
    Render(view)


toggle_all_visibility()
