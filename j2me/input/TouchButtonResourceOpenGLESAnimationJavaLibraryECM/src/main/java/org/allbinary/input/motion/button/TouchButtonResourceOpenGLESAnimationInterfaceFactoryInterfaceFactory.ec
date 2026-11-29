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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"
import "OpenGLImageCacheFactory"
import "Features"
import "OpenGLFeatureFactory"

public class TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory : TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
{
public:
   TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0()
   {
      {
        jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(JR_lit("OpenGL TouchButton Animations"));
      }
      return this;
   }
   virtual void init(int level)
   {
        TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::initImageCache(OpenGLImageCacheFactory_getInstance(), level);
   }
   virtual bool isFeature()
   {
      Features jtemp1;
      OpenGLFeatureFactory jtemp2;
        jtemp2 = OpenGLFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isDefault(jtemp2.OPENGL)) {
            return true;
        } else {
            return false;
        }
   }
};


void TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


