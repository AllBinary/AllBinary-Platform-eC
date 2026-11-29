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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLConfiguration"
import "Features"
import "OpenGLFeatureFactory"

public class OpenGLFeatureUtil : JObject
{
public:
   bool anyThreed;
   OpenGLFeatureUtil jinit_OpenGLFeatureUtil_0()
   {
      jinit_JObject_0();
      {
        OpenGLConfiguration openGLConfiguration;
        Features features;
        OpenGLFeatureFactory openGLFeatureFactory;
        openGLConfiguration = OpenGLConfiguration_getInstance();
        features = Features_getInstance();
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        this.anyThreed = openGLConfiguration.isOpenGL() && (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D));
      }
      return this;
   }
   virtual bool isAnyThreed()
   {
        return this.anyThreed;
   }
};

OpenGLFeatureUtil OpenGLFeatureUtil_instance;

void OpenGLFeatureUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLFeatureUtil_instance = (OpenGLFeatureUtil { }).jinit_OpenGLFeatureUtil_0();
}

OpenGLFeatureUtil OpenGLFeatureUtil_getInstance()
{
        return (OpenGLFeatureUtil_jclinit(), OpenGLFeatureUtil_instance);
}


