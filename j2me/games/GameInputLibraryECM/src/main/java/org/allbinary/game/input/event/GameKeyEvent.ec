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
// package org.allbinary.game.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "NullUtil"
import "StringMaker"

public class GameKeyEvent : AllBinaryEventObject
{
public:
   int sourceId;
   bool repeated;
   int key;
   int gameActionKey;
   int originalKey;
   GameKeyEvent jinit_GameKeyEvent_6(JObject anyType, int sourceId, int originalKey, int gameActionKey, int key, bool repeated)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.sourceId = sourceId;
        this.setOriginalKey(originalKey);
        this.key = key;
        this.setGameActionKey(gameActionKey);
        this.setRepeatEvents(repeated);
      }
      return this;
   }
   virtual void init(JObject anyType)
   {
        this.setSource(anyType);
   }
   void setRepeatEvents(bool repeated)
   {
        this.repeated = repeated;
   }
   virtual bool hasRepeatEvents()
   {
        return this.repeated;
   }
   virtual int getKey()
   {
        return this.key;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("\nKey: "));
        stringBuffer.appendint(this.getKey());
        return stringBuffer.toString();
   }
   virtual int getOriginalKey()
   {
        return this.originalKey;
   }
   virtual void setOriginalKey(int originalKey)
   {
        this.originalKey = originalKey;
   }
   virtual int getGameActionKey()
   {
        return this.gameActionKey;
   }
   virtual void setGameActionKey(int gameActionKey)
   {
        this.gameActionKey = gameActionKey;
   }
   virtual int getSourceId()
   {
        return this.sourceId;
   }
};

GameKeyEvent GameKeyEvent_NONE;

void GameKeyEvent_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameKeyEvent_NONE = (GameKeyEvent { }).jinit_GameKeyEvent_6(jtemp1.NULL_OBJECT, -1, -1, -1, -1, false);
}

GameKeyEvent GameKeyEvent_createEvent(JObject anyType, int sourceId, int key)
{
        return (GameKeyEvent { }).jinit_GameKeyEvent_6(anyType, sourceId, 0, 0, key, false);
}


