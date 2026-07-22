local Shared = {}

---@module Configuration
local Configuration = require(script.Configuration)

---@module Networking.Network
local Network = require(script.Networking.Network)

---@module Signals.Signal
local Signal = require(script.Signals.Signal)

---@module Cleanup.Janitor
local Janitor = require(script.Cleanup.Janitor)

---@module Data.DataStore
local DataStore = require(script.Data.DataStore)

---@module Utils.Logger
local Logger = require(script.Utils.Logger)

---@module Utils.Promise
local Promise = require(script.Utils.Promise)

---@module Types.Guards
local Guards = require(script.Types.Guards)

Shared.Configuration = Configuration
Shared.Network = Network
Shared.Signal = Signal
Shared.Janitor = Janitor
Shared.DataStore = DataStore
Shared.Logger = Logger
Shared.Promise = Promise
Shared.Guards = Guards

return Shared
