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
import "LogUtil"
import "GameNotificationHud"
import "BasicHudFactory"
import "NoGameGameNotificationHud"
import "CommonStrings"

public class NoGameNotificationHudSingleton : JObject
{
public:
   LogUtil logUtil;
   GameNotificationHud gameNotificationHud;

   void jfields_NoGameNotificationHudSingleton()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameNotificationHud = (GameNotificationHud_jclinit(), GameNotificationHud_NULL_GAME_NOTIFICATION);
   }
   NoGameNotificationHudSingleton jinit_NoGameNotificationHudSingleton_0()
   {
      jinit_JObject_0();
      jfields_NoGameNotificationHudSingleton();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicHudFactory basicHudFactory;
            basicHudFactory = BasicHudFactory_getInstance();
            this.gameNotificationHud = (NoGameGameNotificationHud { }).jinit_NoGameGameNotificationHud_0();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual GameNotificationHud getGameNotificationHud()
   {
        return this.gameNotificationHud;
   }
};

NoGameNotificationHudSingleton NoGameNotificationHudSingleton_instance;

void NoGameNotificationHudSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoGameNotificationHudSingleton_instance = (NoGameNotificationHudSingleton { }).jinit_NoGameNotificationHudSingleton_0();
}

NoGameNotificationHudSingleton NoGameNotificationHudSingleton_getInstance()
{
        return (NoGameNotificationHudSingleton_jclinit(), NoGameNotificationHudSingleton_instance);
}


