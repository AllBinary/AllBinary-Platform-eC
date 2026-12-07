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
import "OpenGLFeatureFactory"
import "Features"
import "BasicArrayListD"
import "BasicArrayList"
import "GameFeatureChoiceGroups"

public class OpenGLOptions : JObject
{
public:

   OpenGLOptions jinit_OpenGLOptions_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init()
   {
      Features jtemp1;
      GameFeatureChoiceGroups jtemp2;
      GameFeatureChoiceGroups jtemp3;
      GameFeatureChoiceGroups jtemp4;
        OpenGLFeatureFactory openGLFeatureFactory;
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(openGLFeatureFactory.OPENGL_OPTIONS)) {
            BasicArrayList openGLMultipleList;
            BasicArrayList openGLVersionSelectorMultipleList;
            BasicArrayList openGLImageColorMultipleList;
            openGLMultipleList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            openGLMultipleList.add(openGLFeatureFactory.OPENGL);
            jtemp2 = GameFeatureChoiceGroups_getMultipleInstance();
            jtemp2.add(JR_lit("OpenGL (Complete Restart)"), openGLMultipleList);
            openGLVersionSelectorMultipleList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            openGLVersionSelectorMultipleList.add(openGLFeatureFactory.OPENGL_AUTO_SELECT);
            openGLVersionSelectorMultipleList.add(openGLFeatureFactory.OPENGL_MINIMUM);
            jtemp3 = GameFeatureChoiceGroups_getExclusiveInstance();
            jtemp3.add(JR_lit("OpenGL Version Selector"), openGLVersionSelectorMultipleList);
            openGLImageColorMultipleList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            openGLImageColorMultipleList.add(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
            openGLImageColorMultipleList.add(openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888);
            jtemp4 = GameFeatureChoiceGroups_getExclusiveInstance();
            jtemp4.add(JR_lit("OpenGL Image Color RGBA"), openGLImageColorMultipleList);
        }
   }
};


void OpenGLOptions_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


