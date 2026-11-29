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
// package org.allbinary.logic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Vector"

public class VectorUtil : JObject
{
public:

   VectorUtil jinit_VectorUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int getSize(JObject anyType)
   {
        Vector vector;
        vector = ((Vector)(anyType));
        return vector.size();
   }
   virtual JObject elementAt(JObject anyType, int index)
   {
        Vector vector;
        vector = ((Vector)(anyType));
        return vector.elementAt(index);
   }
};

VectorUtil VectorUtil_instance;

void VectorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VectorUtil_instance = (VectorUtil { }).jinit_VectorUtil_0();
}

VectorUtil VectorUtil_getInstance()
{
        return (VectorUtil_jclinit(), VectorUtil_instance);
}


