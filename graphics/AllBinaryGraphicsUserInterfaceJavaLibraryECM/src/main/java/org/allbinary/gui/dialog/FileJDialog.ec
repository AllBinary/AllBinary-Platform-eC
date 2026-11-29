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
// package org.allbinary.gui.dialog
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JDialog"
import "LogUtil"
import "FileJDialogListenerInterface"
import "Frame"
import "JFileChooser"
import "WindowConstants"
import "ActionListener"
import "ActionEvent"
import "File"
import "EventQueue"
import "ARunnable"
import "JFrame"

public class FileJDialog : JDialog
{
public:
   LogUtil logUtil;
   JObject finishedListenerInterface;
   JFileChooser jFileChooser1;

   void jfields_FileJDialog()
   {
    this.logUtil = LogUtil_getInstance();
   }
   FileJDialog jinit_FileJDialog_0()
   {
      JFileChooser jtemp1;
      {
        jinit_JDialog_0();
        jfields_FileJDialog();
        this.initComponents();
        jtemp1 = this.getJFileChooser1();
        jtemp1.setMultiSelectionEnabled(true);
      }
      return this;
   }
   FileJDialog jinit_FileJDialog_2(Frame parent, bool modal)
   {
      JFileChooser jtemp2;
      {
        jinit_JDialog_2(parent, modal);
        jfields_FileJDialog();
        this.initComponents();
        jtemp2 = this.getJFileChooser1();
        jtemp2.setMultiSelectionEnabled(true);
      }
      return this;
   }
   virtual void addFinishedListener(JObject finishedListenerInterface)
   {
        this.finishedListenerInterface = finishedListenerInterface;
   }
   void initComponents()
   {
        GroupLayout layout;
        this.jFileChooser1 = (JFileChooser { }).jinit_JFileChooser_0();
        this.setDefaultCloseOperation(WindowConstants_DISPOSE_ON_CLOSE);
        this.jFileChooser1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this.getContentPane());
        
        this.getContentPane().setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(org_jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).add(this.jFileChooser1, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap()));
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().addContainerGap().add(this.jFileChooser1, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        this.pack();
   }
   void jFileChooser1ActionPerformed(ActionEvent evt)
   {
      JFileChooser jtemp12;
      JFileChooser jtemp13;
      JFileChooser jtemp14;
        File * files;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Starting Action Command: ")), JR_ofObject(evt.getActionCommand())), this, JR_lit("ActionPerformed"));
        jtemp12 = this.getJFileChooser1();
        files = jtemp12.getSelectedFiles();
        jtemp13 = this.getJFileChooser1();
        if (evt.getActionCommand() == jtemp13.CANCEL_SELECTION) {
            this.setVisible(false);
        }
        jtemp14 = this.getJFileChooser1();
        if (evt.getActionCommand() == jtemp14.APPROVE_SELECTION) {
            if (files != null && JR_len(files) > 0) {
                ((void (*)(void *, void *))JR_method(this.finishedListenerInterface, "onFiles"))(this.finishedListenerInterface, files);
            }
        }
   }
   virtual JFileChooser getJFileChooser1()
   {
        return this.jFileChooser1;
   }
   virtual void setJFileChooser1(JFileChooser jFileChooser1)
   {
        this.jFileChooser1 = jFileChooser1;
   }
};


void FileJDialog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void FileJDialog_main_(JString * args)
{
        EventQueue_invokeLater(null /* Java anonymous class of ARunnable: not converted */);
}


