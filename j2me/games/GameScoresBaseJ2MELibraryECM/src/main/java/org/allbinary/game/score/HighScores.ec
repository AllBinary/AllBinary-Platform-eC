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
import "HighScoresInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "HighScore"
import "StringMaker"
import "CommonSeps"
import "CommonLabels"

public class HighScores : JObject
{
public:
   BasicArrayList orderedHighScoresList;
   JString name;
   JString heading;
   JString columnOneHeading;
   JString columnTwoHeading;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresInterface") || JObject::jimplements(jname);
   }

   void jfields_HighScores()
   {
    this.orderedHighScoresList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.columnOneHeading = JR_lit("Name");
   }
   HighScores jinit_HighScores_3(JString name, JString heading, JString columnTwoHeading)
   {
      jinit_JObject_0();
      jfields_HighScores();
      {
        this.name = name;
        this.heading = heading;
        this.columnTwoHeading = columnTwoHeading;
      }
      return this;
   }
   virtual void setList(BasicArrayList orderedHighScoresList)
   {
        this.orderedHighScoresList = orderedHighScoresList;
   }
   virtual BasicArrayList getList()
   {
        return this.orderedHighScoresList;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual int getTotal()
   {
      BasicArrayList jtemp1;
        jtemp1 = this.getList();
        return jtemp1.size();
   }
   virtual void addHighScore(HighScore newHighScore)
   {
        this.orderedHighScoresList.add(newHighScore);
   }
   virtual JString getHeading()
   {
        return this.heading;
   }
   virtual JString getColumnOneHeading()
   {
        return this.columnOneHeading;
   }
   virtual JString getColumnTwoHeading()
   {
        return this.columnTwoHeading;
   }
   virtual bool isBestScore(HighScore newHighScore)
   {
        return false;
   }
   virtual JString toString()
   {
      CommonSeps jtemp2;
      CommonLabels jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("HighScores: "));
        stringBuffer.append(this.heading);
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.SPACE);
        jtemp3 = CommonLabels_getInstance();
        stringBuffer.append(jtemp3.TOTAL_LABEL);
        stringBuffer.appendint(this.orderedHighScoresList.size());
        return stringBuffer.toString();
   }
};


void HighScores_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


