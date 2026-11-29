/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Stack"

public class ABStack : Stack
{
public:

   ABStack jinit_ABStack_0()
   {
      jinit_Stack_0();
      return this;
   }
   virtual JObject push(JObject item)
   {
        return Stack::push(item);
   }
   virtual JObject pop()
   {
        return Stack::pop();
   }
   virtual JObject peek()
   {
        return Stack::peek();
   }
   virtual bool empty()
   {
        return Stack::empty();
   }
   virtual int search(JObject obj)
   {
        return Stack::search(obj);
   }
   virtual bool removeElement(JObject obj)
   {
        return Stack::removeElement(obj);
   }
};


void ABStack_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


