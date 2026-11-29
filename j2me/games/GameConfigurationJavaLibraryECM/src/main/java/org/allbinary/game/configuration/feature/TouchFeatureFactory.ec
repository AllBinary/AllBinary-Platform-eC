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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchFeature"

public class TouchFeatureFactory : JObject
{
public:
   TouchFeature TOUCH_ENABLED;
   TouchFeature SHOW_SCREEN_BUTTONS;
   TouchFeature AUTO_HIDE_SHOW_SCREEN_BUTTONS;
   TouchFeature HIDE_SCREEN_BUTTONS;

   void jfields_TouchFeatureFactory()
   {
    this.TOUCH_ENABLED = (TouchFeature { }).jinit_TouchFeature_1(JR_lit("Touch Enabled"));
    this.SHOW_SCREEN_BUTTONS = (TouchFeature { }).jinit_TouchFeature_1(JR_lit("Show"));
    this.AUTO_HIDE_SHOW_SCREEN_BUTTONS = (TouchFeature { }).jinit_TouchFeature_1(JR_lit("Auto Hide (One Level)"));
    this.HIDE_SCREEN_BUTTONS = (TouchFeature { }).jinit_TouchFeature_1(JR_lit("Hide"));
   }
   TouchFeatureFactory jinit_TouchFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_TouchFeatureFactory();
      {
      }
      return this;
   }
};

TouchFeatureFactory TouchFeatureFactory_instance;

void TouchFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchFeatureFactory_instance = (TouchFeatureFactory { }).jinit_TouchFeatureFactory_0();
}

TouchFeatureFactory TouchFeatureFactory_getInstance()
{
        return (TouchFeatureFactory_jclinit(), TouchFeatureFactory_instance);
}


