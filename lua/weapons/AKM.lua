// In P416.lua, I said,
// "NOTE: Dunia II most likely uses looping gunfire sounds, I have no idea. This is why this P416 sounds shit.
// I cannot really do anything about the sound without Buu342, as I don't have Far Cry 3 installed, nor do I know how to rip sounds."
// and this still affects this. BUT! The AK has a much simpler sound, and this recreation sounds good enough.

DEFINE_BASECLASS "BaseBulletWeapon_DEPRECATED"

SWEP.Category = "Assault Rifles"
SWEP.PrintName = "#AKM"
SWEP.Instructions = "Primary to shoot."
SWEP.Purpose = "A weapon exclusive to the Rook Islands. Resembles an AK-74, AK-103, AKM, and Norinco Type 56-2 all at the same time."
SWEP.ViewModel = "models/weapons/c_ak47.mdl"
SWEP.WorldModel = "models/weapons/FC3W/FC3AK47w.mdl"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "SMG1"
SWEP.Primary_flDelay = .0899
SWEP.Primary_flSpreadX = .0073
SWEP.Primary_flSpreadY = .0073
SWEP.Primary_flDamage = 40
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Ammo = ""
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Weight = 1
SWEP.Slot = 2
SWEP.DrawAmmo = true
SWEP.Crosshair = "Rifle"
SWEP.flRecoil = 1.6
SWEP.sAimSound = "BaseWeapon_Aim_Rifle"
SWEP.sHoldType = "AR2"
SWEP.vViewModelAim = Vector( -10.304, -2.94, 1.1 )
SWEP.vViewModelAimAngle = Vector( -1.29, -1.453, -.784 )
SWEP.__VIEWMODEL_FULLY_MODELED__ = true
SWEP.flSwayStabilizer = .7
SWEP.flAimSway = .05
SWEP.flViewModelX = -3.5
SWEP.flAimShoot = 1.5
SWEP.flIronsightCloseness = -.5
SWEP.bPreventIronsightReloads = true

function SWEP:GetReloadActivity( bOneInTheChamber ) return bOneInTheChamber && ACT_VM_RELOAD || ACT_VM_RELOAD_EMPTY end

sound.Add {
	name = "AKMShot",
	channel = CHAN_WEAPON,
	level = 150,
	pitch = { 85, 115 },
	sound = "^AK47Shot.wav"
}
SWEP.sSound = "AKMShot"

//	sound.Add {
//		name = "AKMShotAuto",
//		channel = CHAN_AUTO,
//		level = 150,
//		pitch = { 90, 110 },
//		sound = "^AK47Shot.wav"
//	}
//	SWEP.sSoundAuto = "AKMShotAuto"

sound.Add {
	name = "Weapon_Cak47.Magin",
	channel = CHAN_ITEM,
	level = 100,
	sound = "AKM/MagIn.wav"
}
sound.Add {
	name = "Weapon_Cak47.Magout",
	channel = CHAN_ITEM,
	level = 100,
	sound = "AKM/MagOut.wav"
}
sound.Add {
	name = "Weapon_Cak47.Bolt",
	channel = CHAN_ITEM,
	level = 100,
	sound = "AKM/Bolt.wav"
}
sound.Add {
	name = "Weapon_Cak47.Move",
	channel = CHAN_ITEM,
	level = 100,
	sound = "AKM/Move.wav"
}
sound.Add {
	name = "Weapon_Cak47.Move2",
	channel = CHAN_ITEM,
	level = 100,
	sound = "AKM/Move2.wav"
}

list.Add( "NPCUsableWeapons", { class = "AKM", title = "#AKM", category = SWEP.Category } )

function SWEP:DrawWorldModel()
	self:DrewWorldModelAndUsedRenderOverrides()
	local pOwner = self:GetOwner()
	if !IsValid( pOwner ) then self:SetRenderOrigin( nil ) self:SetRenderAngles( nil ) self:DrawModel() return end
	local tHand = pOwner:GetAttachment( pOwner:LookupAttachment "anim_attachment_rh" ) if !tHand then return end
	local ang = tHand.Ang
	local vOffset = ang:Right() * 1.5 + ang:Forward() * -13 + ang:Up() * 1
	ang:RotateAroundAxis( ang:Right(), 10 )
	self:SetRenderOrigin( tHand.Pos + vOffset )
	self:SetRenderAngles( ang )
	self:DrawModel()
end

function SWEP:GetMuzzleFlashPosition()
	local pOwner = self:GetOwner()
	if pOwner == LocalPlayer() && !pOwner:ShouldDrawLocalPlayer() then return end
	return self:GetPos() + self:GetAngles():Forward() * 41 - self:GetAngles():Up()
end
