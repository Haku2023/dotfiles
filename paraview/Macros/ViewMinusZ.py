from paraview.simple import *

view = GetActiveViewOrCreate("RenderView")

# View from +Y direction: camera is on +Y looking toward origin
view.CameraPosition = [0, 0, -1]
view.CameraFocalPoint = [0, 0, 0]
view.CameraViewUp = [0, 0, 1]

ResetCamera()
Render()
