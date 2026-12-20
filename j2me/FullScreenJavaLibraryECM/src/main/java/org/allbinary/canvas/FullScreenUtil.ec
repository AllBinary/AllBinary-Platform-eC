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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableCanvas"
import "Canvas"
import "CommandListener"
import "MainFeatureFactory"
import "Features"

public class FullScreenUtil : JObject
{
public:

   FullScreenUtil jinit_FullScreenUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void initOnRun(Canvas fullScreenInterface, JObject commandListener)
   {
        (((RunnableCanvas)(fullScreenInterface))).waitOnNotify(0);
        if (commandListener != null) {
            this.init(fullScreenInterface);
        }
   }
   virtual void init(Canvas fullScreenInterface)
   {
        MainFeatureFactory mainFeatureFactory;
        Features features;
        mainFeatureFactory = MainFeatureFactory_getInstance();
        features = Features_getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN)) {
            fullScreenInterface.setFullScreenMode_1_boolean(true);
        } else {
            fullScreenInterface.setFullScreenMode_1_boolean(false);
        }
   }
   virtual bool isScreenChange(bool isFullScreen)
   {
        MainFeatureFactory mainFeatureFactory;
        Features features;
        mainFeatureFactory = MainFeatureFactory_getInstance();
        features = Features_getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN) != isFullScreen) {
            return true;
        }
        return false;
   }
   virtual bool isScreenChangeCanvas(Canvas fullScreenInterface)
   {
        return this.isScreenChange(fullScreenInterface.isFullScreenMode_0());
   }
};

FullScreenUtil FullScreenUtil_instance;

void FullScreenUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FullScreenUtil_instance = (FullScreenUtil { }).jinit_FullScreenUtil_0();
}

FullScreenUtil FullScreenUtil_getInstance()
{
        return (FullScreenUtil_jclinit(), FullScreenUtil_instance);
}


