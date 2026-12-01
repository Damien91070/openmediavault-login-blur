<?php
// SPDX-License-Identifier: GPL-3.0-or-later
class LoginBlurModule extends \OMV\Engine\Module\ServiceAbstract implements \OMV\Engine\Notify\IListener
{
    public function getName()
    {
        return "loginblur";
    }

    public function bindListeners(\OMV\Engine\Notify\Dispatcher $dispatcher)
    {
        $dispatcher->addListener(
            OMV_NOTIFY_MODIFY,
            "org.openmediavault.conf.system.loginblur",
            [ $this, "setDirty" ]
        );
    }
}
