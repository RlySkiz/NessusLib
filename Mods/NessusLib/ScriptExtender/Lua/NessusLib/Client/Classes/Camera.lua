---@class Camera: MetaClass
---@field SnapCameraTo fun(entity:EntityHandle)
local Camera = _Class:Create("Camera", nil, {
})

---@param entity EntityHandle
function Camera.SnapCameraTo(entity)
    assert(type(entity)~= "string", __Warn("Expecting an EntityHandle")) -- Expecting EntityHandle because it can be used to also snap to objects without an uuid
    local position = entity.Transform.Transform.Translate
    local camera = Ext.Entity.GetAllEntitiesWithComponent("GameCameraBehavior")[1]

    camera.GameCameraBehavior.Targets = {}
    camera.GameCameraBehavior.PlayerInControl = true
    camera.GameCameraBehavior.TrackTarget = nil

    camera.GameCameraBehavior.TargetDestination = position
end

return Camera