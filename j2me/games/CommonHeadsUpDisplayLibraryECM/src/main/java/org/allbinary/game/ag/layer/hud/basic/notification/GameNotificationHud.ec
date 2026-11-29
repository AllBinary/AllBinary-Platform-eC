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
import "BasicHud"
import "GameNotificationListenerInterface"
import "BasicHudFactory"
import "BasicColorFactory"
import "BasicColor"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameNotification"
import "GameNotificationEvent"
import "Graphics"

public class GameNotificationHud : BasicHud
{
public:
   JString METHOD_NAME;
   GameNotificationEvent lastGameNotificationEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameNotificationListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicHud::jimplements(jname);
   }

   void jfields_GameNotificationHud()
   {
    this.METHOD_NAME = JR_lit("onGameNotificationEvent");
    this.lastGameNotificationEvent = (GameNotification_jclinit(), GameNotification_NULL_GAME_NOTIFICATION_EVENT);
   }
   GameNotificationHud jinit_GameNotificationHud_4(int location, int direction, int bufferZone, BasicColor basicColor)
   {
      {
        jinit_BasicHud_4(location, direction, bufferZone, basicColor);
        jfields_GameNotificationHud();
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp4;
        jtemp4 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp4.PERFORMANCE_MESSAGE, this);
   }
   virtual void onGameNotificationEvent(GameNotificationEvent gameNotificationEvent)
   {
        if (this.lastGameNotificationEvent != gameNotificationEvent) {
            this.lastGameNotificationEvent = gameNotificationEvent;
            this.logUtil.putF(gameNotificationEvent.getString(), this, this.METHOD_NAME);
        }
        this.add(gameNotificationEvent.getString(), gameNotificationEvent.getSeconds(), gameNotificationEvent.getBasicColorP(), gameNotificationEvent.getPermanent());
   }
   virtual void add(JString string, Integer seconds, BasicColor basicColor, Boolean permanent)
   {
   }
   virtual void processTick()
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void clear()
   {
   }
};

GameNotificationHud GameNotificationHud_NULL_GAME_NOTIFICATION;

void GameNotificationHud_jclinit()
{
   static bool jdone = false;
      BasicHudFactory jtemp1;
      BasicHudFactory jtemp2;
      BasicColorFactory jtemp3;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicHudFactory_getInstance();
    jtemp2 = BasicHudFactory_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    
   GameNotificationHud_NULL_GAME_NOTIFICATION = (GameNotificationHud { }).jinit_GameNotificationHud_4(jtemp1.TOPCENTER, jtemp2.HORIZONTAL, 0, jtemp3.RED);
}


