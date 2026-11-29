/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "OpenGLVUtilBase"

public class OpenGLVUtil : OpenGLVUtilBase
{
public:

   OpenGLVUtil jinit_OpenGLVUtil_0()
   {
      jinit_OpenGLVUtilBase_0();
      return this;
   }
};

OpenGLVUtil OpenGLVUtil_instance;

void OpenGLVUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLVUtil_instance = (OpenGLVUtil { }).jinit_OpenGLVUtil_0();
}

OpenGLVUtil OpenGLVUtil_getInstance()
{
        return (OpenGLVUtil_jclinit(), OpenGLVUtil_instance);
}


