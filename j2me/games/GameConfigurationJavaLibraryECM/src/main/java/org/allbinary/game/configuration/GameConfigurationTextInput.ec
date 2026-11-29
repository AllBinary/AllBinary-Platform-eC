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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "ABHashtable"
import "StringUtil"
import "TextField"

public class GameConfigurationTextInput : JObject
{
public:
   JString label;
   JString text;

   void jfields_GameConfigurationTextInput()
   {
      StringUtil jtemp2;
      StringUtil jtemp3;
    jtemp2 = StringUtil_getInstance();
    this.label = jtemp2.EMPTY_STRING;
    jtemp3 = StringUtil_getInstance();
    this.text = jtemp3.EMPTY_STRING;
   }
   GameConfigurationTextInput jinit_GameConfigurationTextInput_2(JString label, JString text)
   {
      jinit_JObject_0();
      jfields_GameConfigurationTextInput();
      {
        this.setText(text);
        this.setLabel(label);
        (GameConfigurationTextInput_jclinit(), GameConfigurationTextInput_hashtable).put_2_ObjectObject(this.getLabel(), this);
      }
      return this;
   }
   virtual void setText(JString text)
   {
        this.text = text;
   }
   virtual JString getText()
   {
        return this.text;
   }
   virtual void setLabel(JString label)
   {
        this.label = label;
   }
   virtual JString getLabel()
   {
        return this.label;
   }
};

ABHashtable GameConfigurationTextInput_hashtable;
GameConfigurationTextInput GameConfigurationTextInput_SIMULATOR_IP;
GameConfigurationTextInput GameConfigurationTextInput_SIMULATOR_PORT;

void GameConfigurationTextInput_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   GameConfigurationTextInput_hashtable = jtemp1.createHashtable();
   
   GameConfigurationTextInput_SIMULATOR_IP = (GameConfigurationTextInput { }).jinit_GameConfigurationTextInput_2(JR_lit("IP: "), JR_lit("192.168.1.3"));
   
   GameConfigurationTextInput_SIMULATOR_PORT = (GameConfigurationTextInput { }).jinit_GameConfigurationTextInput_2(JR_lit("Port: "), JR_lit("8010"));
}

void GameConfigurationTextInput_update(TextField textField)
{
        JObject anyType;
        GameConfigurationTextInput gameConfigurationTextInput;
        anyType = ((JObject)(textField.getLabel()));
        gameConfigurationTextInput = ((GameConfigurationTextInput)((GameConfigurationTextInput_jclinit(), GameConfigurationTextInput_hashtable).get_(anyType)));
        gameConfigurationTextInput.setText(textField.getString());
}

ABHashtable GameConfigurationTextInput_getHashtable()
{
        return (GameConfigurationTextInput_jclinit(), GameConfigurationTextInput_hashtable);
}


