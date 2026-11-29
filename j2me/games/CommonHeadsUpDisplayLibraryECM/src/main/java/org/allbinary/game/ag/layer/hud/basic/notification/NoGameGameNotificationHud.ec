/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameNotificationHud"
import "BasicHudFactory"
import "BasicColorFactory"

public class NoGameGameNotificationHud : GameNotificationHud
{
public:
   NoGameGameNotificationHud jinit_NoGameGameNotificationHud_0()
   {
      BasicHudFactory jtemp1;
      BasicHudFactory jtemp2;
      BasicColorFactory jtemp3;
      {
        jtemp1 = BasicHudFactory_getInstance();
        jtemp2 = BasicHudFactory_getInstance();
        jtemp3 = BasicColorFactory_getInstance();
        jinit_GameNotificationHud_4(jtemp1.TOPCENTER, jtemp2.HORIZONTAL, 2, jtemp3.RED);
        this.updateMaxWidth = 40;
        this.updateMaxHeight = 14;
      }
      return this;
   }
};


void NoGameGameNotificationHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


