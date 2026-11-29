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
// package org.allbinary.input.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "HashMap"
import "BasicArrayListD"
import "BasicArrayList"

public class InputImageType : JObject
{
public:
   JString name;
   int index;
   InputImageType jinit_InputImageType_2(JString name, int index)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.index = index;
        (InputImageType_jclinit(), InputImageType_TYPE_VECTOR).add(this);
        (InputImageType_jclinit(), InputImageType_hashMap).put(this.getName(), this);
      }
      return this;
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_lit("ImageType: ")), JR_ofString(this.getName()));
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual int getIndex()
   {
        return this.index;
   }
};

HashMap InputImageType_hashMap;
BasicArrayList InputImageType_TYPE_VECTOR;
InputImageType InputImageType_CAPTURE;
InputImageType InputImageType_COMPARISON;
InputImageType InputImageType_MOTION;

void InputImageType_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   InputImageType_hashMap = jtemp1.createHashMap();
   
   InputImageType_TYPE_VECTOR = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   
   InputImageType_CAPTURE = (InputImageType { }).jinit_InputImageType_2(JR_lit("Capture"), 0);
   
   InputImageType_COMPARISON = (InputImageType { }).jinit_InputImageType_2(JR_lit("Comparison"), 1);
   
   InputImageType_MOTION = (InputImageType { }).jinit_InputImageType_2(JR_lit("Motion"), 2);
}

InputImageType InputImageType_getInstance1(JString imageTypeString)
{
        return ((InputImageType)((InputImageType_jclinit(), InputImageType_hashMap).get_(imageTypeString)));
}

BasicArrayList InputImageType_getAllAsVector()
{
        return (InputImageType_jclinit(), InputImageType_TYPE_VECTOR);
}


