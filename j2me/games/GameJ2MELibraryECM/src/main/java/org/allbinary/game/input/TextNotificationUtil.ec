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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PrimaryPlayerQueueFactory"
import "ErrorSound"
import "SelectSound"
import "SmallIntegerSingletonFactory"
import "BooleanFactory"
import "GameNotificationEventHandler"
import "GameNotificationEvent"
import "BasicColorFactory"

public class TextNotificationUtil : JObject
{
public:
   Integer TWO;
   Boolean FALSE;
   GameNotificationEventHandler gameNotificationEventHandler;

   void jfields_TextNotificationUtil()
   {
      SmallIntegerSingletonFactory jtemp4;
      BooleanFactory jtemp5;
    jtemp4 = SmallIntegerSingletonFactory_getInstance();
    this.TWO = jtemp4.getAt(2);
    jtemp5 = BooleanFactory_getInstance();
    this.FALSE = jtemp5.FALSE;
    this.gameNotificationEventHandler = GameNotificationEventHandler_getInstance();
   }

   TextNotificationUtil jinit_TextNotificationUtil_0()
   {
      jinit_JObject_0();
      jfields_TextNotificationUtil();
      return this;
   }
   virtual void fireError(JString message)
   {
      PlayerQueue jtemp1;
        jtemp1 = PrimaryPlayerQueueFactory_getInstance();
        jtemp1.add(ErrorSound_getInstance());
        this.fire(message);
   }
   virtual void fireNew(JString message)
   {
      PlayerQueue jtemp2;
        jtemp2 = PrimaryPlayerQueueFactory_getInstance();
        jtemp2.add(SelectSound_getInstance());
        this.fire(message);
   }
   virtual void fireSuccess(JString message)
   {
      PlayerQueue jtemp3;
        jtemp3 = PrimaryPlayerQueueFactory_getInstance();
        jtemp3.add(SelectSound_getInstance());
        this.fire(message);
   }
   virtual void fire(JString message)
   {
      BasicColorFactory jtemp6;
        GameNotificationEvent gameNotificationEvent;
        jtemp6 = BasicColorFactory_getInstance();
        gameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, message, this.TWO, jtemp6.RED, this.FALSE);
        this.gameNotificationEventHandler.fireEvent(gameNotificationEvent);
   }
};

TextNotificationUtil TextNotificationUtil_instance;

void TextNotificationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TextNotificationUtil_instance = (TextNotificationUtil { }).jinit_TextNotificationUtil_0();
}

TextNotificationUtil TextNotificationUtil_getInstance()
{
        return (TextNotificationUtil_jclinit(), TextNotificationUtil_instance);
}


