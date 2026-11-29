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
// package org.allbinary.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "ABHashtable"

public class KeyValueFactory : JObject
{
public:
   ABHashtable MAP;

   void jfields_KeyValueFactory()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.MAP = jtemp1.createHashtable();
   }

   KeyValueFactory jinit_KeyValueFactory_0()
   {
      jinit_JObject_0();
      jfields_KeyValueFactory();
      return this;
   }
   virtual JString get_(JString key)
   {
        if (!this.MAP.containsKey(((JObject)(key)))) {
            return key;
        }
        return ((JString)(this.MAP.get_(((JObject)(key)))));
   }
};

KeyValueFactory KeyValueFactory_instance;

void KeyValueFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   KeyValueFactory_instance = (KeyValueFactory { }).jinit_KeyValueFactory_0();
}

KeyValueFactory KeyValueFactory_getInstance()
{
        return (KeyValueFactory_jclinit(), KeyValueFactory_instance);
}


