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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "DomNodeHelper"
import "NodeList"

public class DomNodeListHelper : JObject
{
public:

   DomNodeListHelper jinit_DomNodeListHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void DomNodeListHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicArrayList DomNodeListHelper_getVector(NodeList nodeList)
{
        BasicArrayList vector;
        int size;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = nodeList.getLength();
        { int index; for (index = 0; index < size; index++) {
            vector.add(DomNodeHelper_getTextNodeValue_1(nodeList.item(index)));
        } }
        return vector;
}


