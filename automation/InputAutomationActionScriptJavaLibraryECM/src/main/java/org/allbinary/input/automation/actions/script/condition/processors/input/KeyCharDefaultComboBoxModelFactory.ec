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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DefaultComboBoxModel"
import "KeySingletonFactory"
import "KeyStroke"
import "KeyStrokeMap"

public class KeyCharDefaultComboBoxModelFactory : JObject
{
public:
   KeyCharDefaultComboBoxModelFactory jinit_KeyCharDefaultComboBoxModelFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void KeyCharDefaultComboBoxModelFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

DefaultComboBoxModel KeyCharDefaultComboBoxModelFactory_getInstance()
{
        DefaultComboBoxModel defaultComboBoxModel;
        Integer * keyArray;
        defaultComboBoxModel = (DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_0();
        keyArray = KeySingletonFactory_getArray();
        { int index; for (index = 0; index < JR_len(keyArray); index++) {
            Integer nextKey;
            KeyStroke keyStroke;
            uint16 keyChar;
            nextKey = keyArray[index];
            keyStroke = KeyStroke_getKeyStroke(nextKey.intValue(), 0);
            keyChar = KeyStrokeMap_getChar(keyStroke);
            defaultComboBoxModel.addElement(JR_ofChar(keyChar));
        } }
        return defaultComboBoxModel;
}


