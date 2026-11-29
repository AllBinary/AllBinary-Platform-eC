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
import "Hashtable"
import "Enumeration"

public class ABHashtable : Hashtable
{
public:
   ABHashtable jinit_ABHashtable_0()
   {
      {
        jinit_Hashtable_0();
      }
      return this;
   }
   virtual int size()
   {
        return Hashtable::size();
   }
   virtual bool isEmpty()
   {
        return Hashtable::isEmpty();
   }
   virtual JObject elements()
   {
        return Hashtable::elements();
   }
   virtual bool contains(JObject value)
   {
        return Hashtable::contains(value);
   }
   virtual bool containsValue(JObject value)
   {
        return Hashtable::containsValue(value);
   }
   virtual bool containsKey(JObject key)
   {
        return Hashtable::containsKey(key);
   }
   virtual JObject get_(JObject key)
   {
        return Hashtable::get_(key);
   }
   virtual void clear()
   {
        Hashtable::clear();
   }
   virtual JObject clone()
   {
        return Hashtable::clone();
   }
   virtual JString toString()
   {
        return Hashtable::toString();
   }
   virtual bool equals(JObject obj)
   {
        return Hashtable::equals(obj);
   }
   virtual int hashCode()
   {
        return Hashtable::hashCode();
   }
};


void ABHashtable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


