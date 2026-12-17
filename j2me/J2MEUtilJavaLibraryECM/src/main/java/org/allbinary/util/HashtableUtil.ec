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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EnumerationUtil"
import "Enumeration"
import "ABHashtable"
import "BasicArrayListS"
import "BasicArrayList"

public class HashtableUtil : JObject
{
public:
   EnumerationUtil enumerationUtil;

   void jfields_HashtableUtil()
   {
    this.enumerationUtil = EnumerationUtil_getInstance();
   }

   HashtableUtil jinit_HashtableUtil_0()
   {
      jinit_JObject_0();
      jfields_HashtableUtil();
      return this;
   }
   virtual void putAll(ABHashtable fromHashtable, ABHashtable hashtable)
   {
        JObject enumeration;
        JObject keyCanBeNull;
        JObject valueCanBeNull;
        enumeration = fromHashtable.keys();
        keyCanBeNull = null;
        valueCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            keyCanBeNull = this.enumerationUtil.nextElement(enumeration);
            valueCanBeNull = hashtable.get_(keyCanBeNull);
            if (valueCanBeNull == null) {
            } else {
                hashtable.put(keyCanBeNull, valueCanBeNull);
            }
        }
   }
   virtual JObject * getKeysAsArray(ABHashtable hashtable)
   {
      int jtemp1;
        JObject * objectArray;
        int index;
        JObject enumeration;
        objectArray = ((JObject *) JR_newArray(sizeof(JObject), hashtable.size()));
        index = 0;
        enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            jtemp1 = index; index++;
            objectArray[JR_index((void *)(objectArray), jtemp1)] = this.enumerationUtil.nextElement(enumeration);
        }
        return objectArray;
   }
   virtual BasicArrayList getKeysAsList(ABHashtable hashtable)
   {
        BasicArrayList list;
        JObject enumeration;
        list = (BasicArrayListS { }).jinit_BasicArrayListS_1(hashtable.size());
        enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            list.add(this.enumerationUtil.nextElement(enumeration));
        }
        return list;
   }
};

HashtableUtil HashtableUtil_instance;

void HashtableUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HashtableUtil_instance = (HashtableUtil { }).jinit_HashtableUtil_0();
}

HashtableUtil HashtableUtil_getInstance()
{
        return (HashtableUtil_jclinit(), HashtableUtil_instance);
}


