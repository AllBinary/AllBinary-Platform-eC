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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TestInputInterface"
import "Graphics"

public class TestInputExample : JObject
{
public:
   int testValue;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TestInputInterface") || !strcmp(jname, "PaintableInterface") || JObject::jimplements(jname);
   }

   TestInputExample jinit_TestInputExample_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void up()
   {
   }
   virtual void down()
   {
   }
   virtual void left()
   {
        this.testValue++;
   }
   virtual void right()
   {
        this.testValue--;
   }
   virtual void strafeLeft()
   {
   }
   virtual void strafeRight()
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};


void TestInputExample_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


