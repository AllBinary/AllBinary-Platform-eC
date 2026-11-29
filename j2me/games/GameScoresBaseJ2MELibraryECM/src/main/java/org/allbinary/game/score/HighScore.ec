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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInfo"
import "ByteArrayOutputStream"
import "DataOutputStream"
import "CommonSeps"
import "StringMaker"

public class HighScore : JObject
{
public:
   int id;
   JString name;
   GameInfo gameInfo;
   int64 score;
   JString scoreString;
   HighScore jinit_HighScore_4(int id, JString name, GameInfo gameInfo, int64 score)
   {
      jinit_JObject_0();
      {
        this.id = id;
        this.name = name;
        this.gameInfo = gameInfo;
        this.score = score;
        this.scoreString = JR_ofLong(this.score);
      }
      return this;
   }
   virtual int getId()
   {
        return this.id;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual int64 getScore()
   {
        return this.score;
   }
   virtual char * getAsBytes()
   {
        ByteArrayOutputStream byteArrayOutputStream;
        DataOutputStream outputStream;
        byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
        outputStream = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(byteArrayOutputStream);
        outputStream.writeUTF(this.getName());
        outputStream.writeLong(this.getScore());
        return byteArrayOutputStream.toByteArray();
   }
   virtual GameInfo getGameInfo()
   {
        return this.gameInfo;
   }
   virtual JString getScoreString()
   {
        return this.scoreString;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        CommonSeps commonSeps;
        commonSeps = CommonSeps_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(this.name);
        jtemp4 = jtemp5.append(commonSeps.COLON);
        jtemp3 = jtemp4.appendlong(this.score);
        jtemp2 = jtemp3.append(commonSeps.FORWARD_SLASH);
        jtemp1 = jtemp2.append(this.scoreString);
        return jtemp1.toString();
   }
};


void HighScore_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


