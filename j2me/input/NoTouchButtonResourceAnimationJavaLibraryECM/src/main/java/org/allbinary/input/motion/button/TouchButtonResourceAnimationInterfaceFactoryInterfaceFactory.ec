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
import "BaseResourceAnimationInterfaceFactoryInterfaceFactory"
import "StdUtil"
import "ImageCacheFactory"
import "ImageCache"
import "ResourceLoadingLevelFactory"
import "Features"
import "OpenGLFeatureFactory"

public class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
public:
   TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(JString name)
   {
      StdUtil jtemp1;
      StdUtil jtemp2;
      StdUtil jtemp3;
      {
        jtemp1 = StdUtil_getInstance();
        jtemp2 = StdUtil_getInstance();
        jtemp3 = StdUtil_getInstance();
        jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, jtemp1.createHashtable(), jtemp2.createHashtable(), jtemp3.createHashtable());
      }
      return this;
   }
   virtual void init(int level)
   {
        this.initImageCache(ImageCacheFactory_getInstance(), level);
   }
   virtual void initImageCache(ImageCache imageCache, int level)
   {
        if (this.isInitialized()) {
            return;
        }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
   }
   virtual bool isLoadingLevel(int level)
   {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_TOUCH.getLevel()) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);
        }
   }
   virtual bool isFeature()
   {
      Features jtemp4;
      OpenGLFeatureFactory jtemp5;
        jtemp5 = OpenGLFeatureFactory_getInstance();
        jtemp4 = Features_getInstance();
        if (!jtemp4.isDefault(jtemp5.OPENGL)) {
            return true;
        } else {
            return false;
        }
   }
};


void TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_createFactory()
{
        return (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory { }).jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(JR_lit("TouchButton Animations"));
}


