<?php
// SPDX-License-Identifier: GPL-3.0-or-later
namespace Engined\Rpc;

class LoginBlur extends \OMV\Rpc\ServiceAbstract
{
    public function getName()
    {
        return "LoginBlur";
    }

    public function initialize()
    {
        $this->registerMethod("getSettings");
        $this->registerMethod("setSettings");
    }

    public function getSettings($params, $context)
    {
        $this->validateMethodContext($context, [
            "role" => OMV_ROLE_ADMINISTRATOR
        ]);
        return \OMV\Config\Database::getInstance()
            ->get("conf.system.loginblur")->getAssoc();
    }

    public function setSettings($params, $context)
    {
        $this->validateMethodContext($context, [
            "role" => OMV_ROLE_ADMINISTRATOR
        ]);
        $this->validateMethodParams($params, "rpc.loginblur.setsettings");
        $object = new \OMV\Config\ConfigObject("conf.system.loginblur");
        $object->setAssoc($params);
        \OMV\Config\Database::getInstance()->set($object);
        return $object->getAssoc();
    }
}
