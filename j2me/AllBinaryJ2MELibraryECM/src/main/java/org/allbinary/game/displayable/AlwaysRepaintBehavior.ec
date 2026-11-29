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
import "RepaintBehavior"
import "Features"
import "OpenGLFeatureFactory"
import "RepaintRunnable"
import "DisplayInfoSingleton"
import "Canvas"

public class AlwaysRepaintBehavior : RepaintBehavior
{
public:
   JString NAME;

   void jfields_AlwaysRepaintBehavior()
   {
    this.NAME = JR_lit("AlwaysRepaintBehavior");
   }

   AlwaysRepaintBehavior jinit_AlwaysRepaintBehavior_0()
   {
      jinit_RepaintBehavior_0();
      jfields_AlwaysRepaintBehavior();
      return this;
   }
   virtual void repaint(Canvas canvas)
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
   virtual void onChangeRepaint(Canvas canvas)
   {
   }
};

AlwaysRepaintBehavior AlwaysRepaintBehavior_instanceC;

void AlwaysRepaintBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AlwaysRepaintBehavior_instanceC = (AlwaysRepaintBehavior { }).jinit_AlwaysRepaintBehavior_0();
}

AlwaysRepaintBehavior AlwaysRepaintBehavior_getInstance()
{
        return (AlwaysRepaintBehavior_jclinit(), AlwaysRepaintBehavior_instanceC);
}


