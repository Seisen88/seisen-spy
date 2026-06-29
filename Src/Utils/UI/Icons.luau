local Icons = {}

type Icon = {
	Url: string,
	Id: number,
	IconName: string,
	ImageRectOffset: Vector2,
	ImageRectSize: Vector2,
}

local LUCIDE_CACHE = "Seisen/Icons/lucide_source.lua"

local Success, IconsModule = pcall(function()
	local body

	local FetchOk, FetchResult = pcall(request, {
		Url = "https://raw.githubusercontent.com/Seisen88/Seisen-Library/main/addons/source.lua",
		Method = "GET",
	})

	if FetchOk and FetchResult.StatusCode >= 200 and FetchResult.StatusCode < 300 then
		body = FetchResult.Body
		pcall(function()
			if not isfolder("Seisen/Icons") then
				makefolder("Seisen/Icons")
			end
			writefile(LUCIDE_CACHE, body)
		end)
	elseif isfile(LUCIDE_CACHE) then
		body = readfile(LUCIDE_CACHE)
	end

	assert(body, "Failed to load lucide icons: no network and no local cache")
	return (loadstring(body))()
end)

function Icons.GetIcon(iconName: string): Icon?
	if not Success then
		return
	end

	local Success, Icon = pcall(IconsModule.GetAsset, iconName)
	if not Success then
		return
	end

	return Icon
end

function Icons.SetIcon(imageInstance: ImageLabel, iconName: string)
	local Icon: Icon? = Icons.GetIcon(iconName)
	if not Icon then
		return
	end

	imageInstance.Image = Icon.Url
	imageInstance.ImageRectOffset = Icon.ImageRectOffset
	imageInstance.ImageRectSize = Icon.ImageRectSize
end

return Icons
