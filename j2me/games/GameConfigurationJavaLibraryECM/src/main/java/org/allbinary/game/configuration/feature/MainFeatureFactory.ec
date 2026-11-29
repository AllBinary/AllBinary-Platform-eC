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
import "Feature"

public class MainFeatureFactory : JObject
{
public:
   Feature FULL_SCREEN;
   Feature TITLE_BAR;
   Feature STATIC;
   Feature LOAD_ONDEMAND;
   Feature LOAD_ALL;

   void jfields_MainFeatureFactory()
   {
    this.FULL_SCREEN = (Feature { }).jinit_Feature_1(JR_lit("Full Screen"));
    this.TITLE_BAR = (Feature { }).jinit_Feature_1(JR_lit("Title Bar"));
    this.STATIC = (Feature { }).jinit_Feature_1(JR_lit("Static Dependent Feature"));
    this.LOAD_ONDEMAND = (Feature { }).jinit_Feature_1(JR_lit("Load OnDemand"));
    this.LOAD_ALL = (Feature { }).jinit_Feature_1(JR_lit("Load All"));
   }

   MainFeatureFactory jinit_MainFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_MainFeatureFactory();
      return this;
   }
};

MainFeatureFactory MainFeatureFactory_instance;

void MainFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MainFeatureFactory_instance = (MainFeatureFactory { }).jinit_MainFeatureFactory_0();
}

MainFeatureFactory MainFeatureFactory_getInstance()
{
        return (MainFeatureFactory_jclinit(), MainFeatureFactory_instance);
}


