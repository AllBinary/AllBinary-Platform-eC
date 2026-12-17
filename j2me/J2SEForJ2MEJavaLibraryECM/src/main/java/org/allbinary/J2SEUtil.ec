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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HashMap"
import "Map"
import "Set"

//J2SEForJ2ME
public class J2SEUtil : JObject
{
public:

   J2SEUtil jinit_J2SEUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject * getHashMapAsArray(HashMap hashMap)
   {
        JObject * objectArray;
        
        objectArray = (void *)(((JObject *)((void * (*)(void *))JR_method(hashMap.keySet(), "toArray"))(hashMap.keySet())));
        return objectArray;
   }
   virtual JObject * getMapAsArray(JObject map)
   {
        JObject * objectArray;
        
        objectArray = (void *)(((JObject *)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(map, "keySet"))(map)), "toArray"))(((JObject)((void * (*)(void *))JR_method(map, "keySet"))(map)))));
        return objectArray;
   }
   virtual JObject * getSetAsArray(JObject set_)
   {
        JObject * objectArray;
        objectArray = (void *)(((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_)));
        return objectArray;
   }
};

J2SEUtil J2SEUtil_instance;

void J2SEUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   J2SEUtil_instance = (J2SEUtil { }).jinit_J2SEUtil_0();
}

J2SEUtil J2SEUtil_getInstance()
{
        return (J2SEUtil_jclinit(), J2SEUtil_instance);
}


