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
import "CloseJDialogListenerInterface"
import "Frame"
import "JButton"
import "JLabel"
import "WindowConstants"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "EventQueue"
import "ARunnable"
import "JFrame"

public class BasicTextJDialog : JDialog
{
public:
   JObject closeListenerInterface;
   JButton jButton1;
   JLabel textJLabel;
   BasicTextJDialog jinit_BasicTextJDialog_3(Frame parent, bool modal, JString text)
   {
      {
        jinit_JDialog_2(parent, modal);
        this.initComponents();
        this.setText(text);
      }
      return this;
   }
   virtual void setText(JString text)
   {
        this.textJLabel.setText(text);
   }
   virtual void addCloseListener(JObject closeListenerInterface)
   {
        this.closeListenerInterface = closeListenerInterface;
   }
   BasicTextJDialog jinit_BasicTextJDialog_1(JString text)
   {
      jinit_JDialog_0();
      {
        this.initComponents();
        this.textJLabel.setText(text);
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout layout;
        this.jButton1 = (JButton { }).jinit_JButton_0();
        this.textJLabel = (JLabel { }).jinit_JLabel_0();
        this.setDefaultCloseOperation(WindowConstants_DISPOSE_ON_CLOSE);
        this.jButton1.setText(JR_lit("OK"));
        this.jButton1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.textJLabel.setText(JR_lit("No Text Set"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this.getContentPane());
        
        this.getContentPane().setLayout(layout);
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.jButton1)).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.textJLabel, GroupLayout_DEFAULT_SIZE, 184, (Short_jclinit(), Short_MAX_VALUE)))).addContainerGap()));
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(20, 20, 20).addComponent(this.textJLabel, GroupLayout_PREFERRED_SIZE, 20, GroupLayout_PREFERRED_SIZE).addGap(30, 30, 30).addComponent(this.jButton1)));
        this.pack();
   }
   void jButton1ActionPerformed(ActionEvent evt)
   {
        this.setVisible(false);
        if (this.closeListenerInterface != null) {
            ((void (*)(void *))JR_method(this.closeListenerInterface, "onClose"))(this.closeListenerInterface);
        }
   }
};


void BasicTextJDialog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void BasicTextJDialog_main_(JString * args)
{
        EventQueue_invokeLater(null /* Java anonymous class of ARunnable: not converted */);
}


