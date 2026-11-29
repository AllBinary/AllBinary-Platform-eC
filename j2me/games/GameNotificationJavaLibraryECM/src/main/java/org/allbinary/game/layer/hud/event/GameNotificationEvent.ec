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
// package org.allbinary.game.layer.hud.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "StringUtil"
import "BasicColorFactory"
import "BasicColor"

public class GameNotificationEvent : AllBinaryEventObject
{
public:
   JString string;
   Integer seconds;
   BasicColor basicColor;
   Boolean removeable;

   void jfields_GameNotificationEvent()
   {
      StringUtil jtemp1;
      BasicColorFactory jtemp2;
    jtemp1 = StringUtil_getInstance();
    this.string = jtemp1.EMPTY_STRING;
    jtemp2 = BasicColorFactory_getInstance();
    this.basicColor = jtemp2.BLACK;
   }
   GameNotificationEvent jinit_GameNotificationEvent_5(JObject anyType, JString string, Integer seconds, BasicColor basicColor, Boolean permanent)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        jfields_GameNotificationEvent();
        this.setString(string);
        this.seconds = seconds;
        this.setBasicColorP(basicColor);
        this.removeable = permanent;
      }
      return this;
   }
   virtual JString getString()
   {
        return this.string;
   }
   virtual Integer getSeconds()
   {
        return this.seconds;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual Boolean getPermanent()
   {
        return this.removeable;
   }
   virtual void setString(JString string)
   {
        this.string = string;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
};


void GameNotificationEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


