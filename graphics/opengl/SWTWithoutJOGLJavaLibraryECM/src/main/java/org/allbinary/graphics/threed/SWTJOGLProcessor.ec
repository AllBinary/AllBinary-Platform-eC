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
// package org.allbinary.graphics.threed
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GLHolder"
import "MIDlet"
import "RatioProcessor"
import "Font"

//SWTWithoutJOGL
public class SWTJOGLProcessor : JObject
{
public:
   GLHolder glHolder;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_SWTJOGLProcessor()
   {
    this.glHolder = null /* Java anonymous class of GLHolder: not converted */;
   }

   SWTJOGLProcessor jinit_SWTJOGLProcessor_0()
   {
      jinit_JObject_0();
      jfields_SWTJOGLProcessor();
      return this;
   }
   virtual void init(JObject display, JObject comp)
   {
   }
   virtual bool isHolderCreated()
   {
        return this.glHolder.isCreated;
   }
   virtual void setRenderer(JObject renderer)
   {
   }
   virtual bool isJOGL()
   {
        return false;
   }
   virtual void createSurface()
   {
   }
   virtual void onSurfaceCreated()
   {
   }
   virtual void onSurfaceChangedForEvent(JObject event)
   {
   }
   virtual void onSurfaceChanged()
   {
   }
   virtual void onSurfaceChangedWH(int width, int height)
   {
   }
   virtual void addListener()
   {
   }
   virtual void addListeners(MIDlet midlet)
   {
   }
   virtual void run()
   {
   }
   virtual void clear()
   {
   }
   virtual void setCustom(int width, int height, float ratio)
   {
   }
   virtual void setRatioProcessor(RatioProcessor ratioProcessor)
   {
   }
   virtual int charWidth(Font font, uint16 ch)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int charsWidth(Font font, uint16 * ch, int offset, int length)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int stringWidth(Font font, JString str)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int substringWidth(Font font, JString str, int offset, int len)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

SWTJOGLProcessor SWTJOGLProcessor_instance;

void SWTJOGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SWTJOGLProcessor_instance = (SWTJOGLProcessor { }).jinit_SWTJOGLProcessor_0();
}

SWTJOGLProcessor SWTJOGLProcessor_getInstance()
{
        return (SWTJOGLProcessor_jclinit(), SWTJOGLProcessor_instance);
}


