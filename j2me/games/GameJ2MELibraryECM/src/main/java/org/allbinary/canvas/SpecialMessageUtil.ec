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
import "StringMaker"
import "Memory"
import "CommonSeps"
import "GameStatisticsFactory"
import "Features"
import "OpenGLFeatureFactory"

public class SpecialMessageUtil : JObject
{
public:

   SpecialMessageUtil jinit_SpecialMessageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString get_()
   {
      CommonSeps jtemp1;
      GameStatisticsFactory jtemp2;
      CommonSeps jtemp3;
      Features jtemp4;
      OpenGLFeatureFactory jtemp5;
      OpenGLFeatureFactory jtemp6;
      OpenGLFeatureFactory jtemp7;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(Memory_getInfo());
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.SPACE);
        jtemp2 = GameStatisticsFactory_getInstance();
        stringBuffer.append(jtemp2.toString());
        jtemp3 = CommonSeps_getInstance();
        stringBuffer.append(jtemp3.SPACE);
        stringBuffer.append(JR_lit(" Option: "));
        jtemp5 = OpenGLFeatureFactory_getInstance();
        jtemp4 = Features_getInstance();
        if (jtemp4.isDefault(jtemp5.OPENGL_AUTO_SELECT)) {
            jtemp7 = OpenGLFeatureFactory_getInstance();
            stringBuffer.append(jtemp7.OPENGL_AUTO_SELECT.getName());
        } else {
            jtemp6 = OpenGLFeatureFactory_getInstance();
            stringBuffer.append(jtemp6.OPENGL_MINIMUM.getName());
        }
        return stringBuffer.toString();
   }
};

SpecialMessageUtil SpecialMessageUtil_SINGLETON;

void SpecialMessageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpecialMessageUtil_SINGLETON = (SpecialMessageUtil { }).jinit_SpecialMessageUtil_0();
}

SpecialMessageUtil SpecialMessageUtil_getInstance()
{
        return (SpecialMessageUtil_jclinit(), SpecialMessageUtil_SINGLETON);
}


