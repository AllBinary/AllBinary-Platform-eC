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
import "HashMap"
import "Map"
import "Set"
import "Map_Entry"

public class ABHashMap : HashMap
{
public:

   ABHashMap jinit_ABHashMap_0()
   {
      jinit_HashMap_0();
      return this;
   }
   virtual int size()
   {
        return HashMap::size();
   }
   virtual bool isEmpty()
   {
        return HashMap::isEmpty();
   }
   virtual JObject get_(JObject key)
   {
        return HashMap::get_(key);
   }
   virtual bool containsKey(JObject key)
   {
        return HashMap::containsKey(key);
   }
   virtual JObject put(JObject key, JObject value)
   {
        return HashMap::put(key, value);
   }
   virtual void putAll(JObject map)
   {
        HashMap::putAll(map);
   }
   virtual JObject remove(JObject key)
   {
        return HashMap::remove(key);
   }
   virtual void clear()
   {
        HashMap::clear();
   }
   virtual bool containsValue(JObject value)
   {
        return HashMap::containsValue(value);
   }
   virtual JObject keySet()
   {
        return HashMap::keySet();
   }
   virtual JObject entrySet()
   {
        return HashMap::entrySet();
   }
   virtual JObject getOrDefault(JObject key, JObject defaultValue)
   {
        return HashMap::getOrDefault(key, defaultValue);
   }
   virtual JObject putIfAbsent(JObject key, JObject value)
   {
        return HashMap::putIfAbsent(key, value);
   }
   virtual JObject clone()
   {
        return HashMap::clone();
   }
};


void ABHashMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


