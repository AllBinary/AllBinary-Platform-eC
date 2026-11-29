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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameNotificationEvent"
import "LicenseStrings"
import "SmallIntegerSingletonFactory"
import "BasicColorFactory"
import "BooleanFactory"
import "PrimaryPlayerQueueFactory"
import "ErrorSound"
import "GameNotificationEventHandler"
import "BasicColor"

public class LockedFeatureNotificationUtil : JObject
{
public:
   GameNotificationEvent gameNotificationEvent;

   void jfields_LockedFeatureNotificationUtil()
   {
      LicenseStrings jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      BasicColorFactory jtemp3;
      BooleanFactory jtemp4;
    jtemp1 = LicenseStrings_getInstance();
    jtemp2 = SmallIntegerSingletonFactory_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    jtemp4 = BooleanFactory_getInstance();
    this.gameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp1.LOCKED, jtemp2.getAt(3), jtemp3.RED, jtemp4.FALSE);
   }

   LockedFeatureNotificationUtil jinit_LockedFeatureNotificationUtil_0()
   {
      jinit_JObject_0();
      jfields_LockedFeatureNotificationUtil();
      return this;
   }
   virtual void fire()
   {
      PlayerQueue jtemp5;
      GameNotificationEventHandler jtemp6;
        jtemp5 = PrimaryPlayerQueueFactory_getInstance();
        jtemp5.add(ErrorSound_getInstance());
        jtemp6 = GameNotificationEventHandler_getInstance();
        jtemp6.fireEvent(this.gameNotificationEvent);
   }
   virtual void fireWithColor(BasicColor basicColor)
   {
      PlayerQueue jtemp7;
      GameNotificationEventHandler jtemp8;
        jtemp7 = PrimaryPlayerQueueFactory_getInstance();
        jtemp7.add(ErrorSound_getInstance());
        this.gameNotificationEvent.setBasicColorP(basicColor);
        jtemp8 = GameNotificationEventHandler_getInstance();
        jtemp8.fireEvent(this.gameNotificationEvent);
   }
};

LockedFeatureNotificationUtil LockedFeatureNotificationUtil_instance;

void LockedFeatureNotificationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LockedFeatureNotificationUtil_instance = (LockedFeatureNotificationUtil { }).jinit_LockedFeatureNotificationUtil_0();
}

LockedFeatureNotificationUtil LockedFeatureNotificationUtil_getInstance()
{
        return (LockedFeatureNotificationUtil_jclinit(), LockedFeatureNotificationUtil_instance);
}


