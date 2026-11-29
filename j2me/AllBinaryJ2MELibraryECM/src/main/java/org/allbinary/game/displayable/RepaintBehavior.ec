/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "Canvas"
import "Features"
import "OpenGLFeatureFactory"
import "RepaintRunnable"
import "DisplayInfoSingleton"

public class RepaintBehavior : JObject
{
public:
   LogUtil logUtil;
   JString NAME;

   void jfields_RepaintBehavior()
   {
    this.logUtil = LogUtil_getInstance();
    this.NAME = JR_lit("RepaintBehavior");
   }

   RepaintBehavior jinit_RepaintBehavior_0()
   {
      jinit_JObject_0();
      jfields_RepaintBehavior();
      return this;
   }
   virtual void repaint(Canvas canvas)
   {
   }
   virtual void onChangeRepaint(Canvas canvas)
   {
      DisplayInfoSingleton jtemp1;
        Features features;
        OpenGLFeatureFactory openGLFeatureFactory;
        features = Features_getInstance();
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL)) {
            jtemp1 = DisplayInfoSingleton_getInstance();
            jtemp1.process();
        } else {
            Thread thread;
            thread = (Thread { }).jinit_Thread_2((RepaintRunnable { }).jinit_RepaintRunnable_1(canvas), this.NAME);
            thread.start();
        }
   }
};

RepaintBehavior RepaintBehavior_instance;

void RepaintBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RepaintBehavior_instance = (RepaintBehavior { }).jinit_RepaintBehavior_0();
}

RepaintBehavior RepaintBehavior_getInstance()
{
        return (RepaintBehavior_jclinit(), RepaintBehavior_instance);
}


