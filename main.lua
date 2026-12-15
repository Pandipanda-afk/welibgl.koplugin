local WidgetContainer = require("ui/widget/container/widgetcontainer")
local UIManager = require("ui/uimanager")
local InfoMessage = require("ui/widget/infomessage")
local _ = require("gettext")
local T = require("ffi/util").template
local API = require("welibgl/api")
local Config = require("welibgl/config")
local UI = require("welibgl/ui")
local Download = require("welibgl/download")

local Plugin = WidgetContainer:extend{ name = "welibgl", is_doc_only = false }

function Plugin:init()
    self.config = Config:new()
    self.api = API:new(self.config:get("api_url"), self.config:get("token"))
    self.downloader = Download:new(self.config:get("download_path"))
    self.plugin_ui = UI:new(self)
    self.ui.menu:registerToMainMenu(self)
end

function Plugin:addToMainMenu(items)
    items.welibgl = {
        text = _("Welib.gl"),
        sorting_hint = "more_tools",
        sub_item_table = {
            { text = _("Catalogue"), callback = function() self.plugin_ui:showCatalog() end },
            { text = _("Rechercher"), callback = function() self.plugin_ui:showSearch() end },
            { text = _("Mes livres"), callback = function() self:showLibrary() end },
            { text = _("Tester la connexion"), callback = function() self:testConnection() end },
            { text = _("Paramètres"), callback = function() self.plugin_ui:showSettings() end },
        },
    }
end

function Plugin:testConnection()
    self.api:getCatalog(1, 1, nil, function()
        UIManager:show(InfoMessage:new{ text = _("Connexion à l’API réussie."), timeout = 3 })
    end, function(err)
        UIManager:show(InfoMessage:new{ text = T(_("Connexion impossible : %1"), tostring(err)), timeout = 6 })
    end)
end

function Plugin:showLibrary()
    self.api:getLibrary(function(data)
        self.plugin_ui:showBooks(self.api:extractBooks(data), _("Mes livres"))
    end, function(err) self.plugin_ui:showError(err) end)
end

function Plugin:downloadBook(book, format)
    local id = book.id or book.book_id
    if not id then self.plugin_ui:showError(_("Identifiant du livre absent.")); return end
    self.downloader:download(id, format, self.api, function(path)
        UIManager:show(InfoMessage:new{ text = T(_("Téléchargé : %1"), path), timeout = 5 })
    end, function(err) self.plugin_ui:showError(err) end)
end

return Plugin
