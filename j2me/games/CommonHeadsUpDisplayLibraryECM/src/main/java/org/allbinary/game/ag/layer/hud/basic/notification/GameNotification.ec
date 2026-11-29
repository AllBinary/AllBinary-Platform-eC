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
import "GameNotificationEvent"
import "NullUtil"
import "StringUtil"
import "BasicColorFactory"
import "BooleanFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicColor"

public class GameNotification : JObject
{
public:
   BasicArrayList stringList;
   BasicArrayList timeList;
   BasicArrayList colorList;

   void jfields_GameNotification()
   {
    this.stringList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.timeList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.colorList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   GameNotification jinit_GameNotification_0()
   {
      jinit_JObject_0();
      jfields_GameNotification();
      return this;
   }
   virtual void add(JString string, Integer seconds, BasicColor basicColor)
   {
        if (!this.stringList.contains(string)) {
            this.stringList.add(string);
            this.timeList.add(seconds);
            this.colorList.add(basicColor);
        }
   }
   virtual void clear()
   {
        this.stringList.clear();
        this.timeList.clear();
        this.colorList.clear();
   }
   virtual int getSize()
   {
        return this.stringList.size();
   }
};

GameNotificationEvent GameNotification_NULL_GAME_NOTIFICATION_EVENT;

void GameNotification_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
      StringUtil jtemp2;
      BasicColorFactory jtemp3;
      BooleanFactory jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    jtemp2 = StringUtil_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    jtemp4 = BooleanFactory_getInstance();
    
   GameNotification_NULL_GAME_NOTIFICATION_EVENT = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(jtemp1.NULL_OBJECT, jtemp2.EMPTY_STRING, (Integer { }).jinit_Integer_1(0), jtemp3.RED, jtemp4.FALSE);
}


