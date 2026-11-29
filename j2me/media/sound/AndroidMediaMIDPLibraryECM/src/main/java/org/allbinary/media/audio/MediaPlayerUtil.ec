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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "MediaPlayer"

public class MediaPlayerUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_MediaPlayerUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   MediaPlayerUtil jinit_MediaPlayerUtil_0()
   {
      jinit_JObject_0();
      jfields_MediaPlayerUtil();
      return this;
   }
   virtual void waitForMediaPlayer(MediaPlayer mediaPlayer)
   {
        JString MESSAGE;
        JString METHOD_NAME;
        int index;
        MESSAGE = JR_lit("Not Stopped Waiting");
        METHOD_NAME = JR_lit("wait");
        index = 0;
        while (mediaPlayer.isPlaying() && index < 50) {
            this.logUtil.putF(MESSAGE, this, METHOD_NAME);
            Thread_sleep_1(100);
            index++;
        }
   }
};

MediaPlayerUtil MediaPlayerUtil_instance;

void MediaPlayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MediaPlayerUtil_instance = (MediaPlayerUtil { }).jinit_MediaPlayerUtil_0();
}

MediaPlayerUtil MediaPlayerUtil_getInstance()
{
        return (MediaPlayerUtil_jclinit(), MediaPlayerUtil_instance);
}


