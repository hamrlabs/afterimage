#import <AVFoundation/AVFoundation.h>

// The game calls these on its main thread. Prepare each voice once, before
// gameplay, so a pickup can overlap a ghost sweep without opening files.
static AVAudioPlayer *players[12];

bool afterimage_sound_load(uint64_t index, const uint8_t *bytes, size_t count) {
    if (index >= 12) return false;
    @autoreleasepool {
        NSData *data = [NSData dataWithBytes:bytes length:count];
        AVAudioPlayer *p = [[AVAudioPlayer alloc] initWithData:data error:nil];
        if (!p || ![p prepareToPlay]) return false;
        players[index] = p;
        if (index == 11) {
            p.numberOfLoops = -1;
            p.volume = 0.34f;
        }
        return true;
    }
}

bool afterimage_sound_play(uint64_t index) {
    if (index >= 12 || !players[index]) return false;
    @autoreleasepool {
        AVAudioPlayer *p = players[index];
        p.currentTime = 0;
        return [p play];
    }
}

void afterimage_sound_music(bool active, bool reset, bool muted) {
    AVAudioPlayer *p = players[11];
    if (!p) return;
    if (reset) p.currentTime = 0;
    p.volume = muted ? 0 : 0.34f;
    if (active) {
        if (!p.playing) [p play];
    } else {
        [p pause];
    }
}

void afterimage_sound_silence(void) {
    for (int i = 0; i < 11; ++i) [players[i] pause];
}
