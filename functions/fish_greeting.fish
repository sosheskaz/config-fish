function fish_greeting
  fortune | cowsay | begin
    if command -q lolcrab
      command lolcrab --lolcat --angle 56 --spread 15
    else
      lolcat
    end
  end
end
